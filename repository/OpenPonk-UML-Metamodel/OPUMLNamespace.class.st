"
A Namespace is an Element in a model that owns and/or imports a set of NamedElements that can be identified by name.
"
Class {
	#name : 'OPUMLNamespace',
	#superclass : 'OPUMLElement',
	#instVars : [
		'elementImports',
		'ownedRules',
		'packageImports'
	],
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing' }
OPUMLNamespace >> elementImports [
	"References the ElementImports owned by the Namespace."
	^ elementImports ifNil: [ elementImports := (OPUMLToManyLinks on: self identity opposite: #importingNamespace:) slotSelector: #elementImports; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLNamespace >> elementImports: anElementImport [
	"References the ElementImports owned by the Namespace."
	self elementImports replaceAllWith: anElementImport
]

{ #category : 'operations - stubs' }
OPUMLNamespace >> excludeCollisionsStub [
	"The query excludeCollisions() excludes from a set of PackageableElements any that would not be distinguishable from each other in this Namespace."
	
	"{OCL} result = (imps->reject(imp1  | imps->exists(imp2 | not imp1.isDistinguishableFrom(imp2, self))))"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLNamespace >> getNamesOfMemberStub [
	"The query getNamesOfMember() gives a set of all of the names that a member would have in a Namespace, taking importing into account. In general a member can have multiple names in a Namespace if it is imported more than once with different aliases."
	
	"{OCL} result = (if self.ownedMember ->includes(element)
then Set{element.name}
else let elementImports : Set(ElementImport) = self.elementImport->select(ei | ei.importedElement = element) in
  if elementImports->notEmpty()
  then
     elementImports->collect(el | el.getName())->asSet()
  else 
     self.packageImport->select(pi | pi.importedPackage.visibleMembers().oclAsType(NamedElement)->includes(element))-> collect(pi | pi.importedPackage.getNamesOfMember(element))->asSet()
  endif
endif)"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLNamespace >> importMembersStub [
	"The query importMembers() defines which of a set of PackageableElements are actually imported into the Namespace. This excludes hidden ones, i.e., those which have names that conflict with names of ownedMembers, and it also excludes PackageableElements that would have the indistinguishable names when imported."
	
	"{OCL} result = (self.excludeCollisions(imps)->select(imp | self.ownedMember->forAll(mem | imp.isDistinguishableFrom(mem, self))))"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLNamespace >> importedMemberStub [
	"The importedMember property is derived as the PackageableElements that are members of this Namespace as a result of either PackageImports or ElementImports."
	
	"{OCL} result = (self.importMembers(elementImport.importedElement->asSet()->union(packageImport.importedPackage->collect(p | p.visibleMembers()))->asSet()))"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLNamespace >> importedMembers [
	"References the PackageableElements that are members of this Namespace as a result of either PackageImports or ElementImports."
	^ #(  )
]

{ #category : 'initialization' }
OPUMLNamespace >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #NamedElement.
	}
]

{ #category : 'initialization' }
OPUMLNamespace >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: self.
]

{ #category : 'accessing' }
OPUMLNamespace >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'operations - stubs' }
OPUMLNamespace >> membersAreDistinguishableStub [
	"The Boolean query membersAreDistinguishable() determines whether all of the Namespace's members are distinguishable within it."
	
	"{OCL} result = (member->forAll( memb |
   member->excluding(memb)->forAll(other |
       memb.isDistinguishableFrom(other, self))))"
	
	self notYetImplemented

]

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLNamespace >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLNamespace >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	^ self ownedRules asArray
]

{ #category : 'accessing' }
OPUMLNamespace >> ownedRules [
	"Specifies a set of Constraints owned by this Namespace."
	^ ownedRules ifNil: [ ownedRules := (OPUMLToManyLinks on: self identity opposite: #context:) slotSelector: #ownedRules; beComposite; beNamespaceMember; yourself ]
]

{ #category : 'accessing' }
OPUMLNamespace >> ownedRules: aConstraint [
	"Specifies a set of Constraints owned by this Namespace."
	self ownedRules replaceAllWith: aConstraint
]

{ #category : 'accessing' }
OPUMLNamespace >> packageImports [
	"References the PackageImports owned by the Namespace."
	^ packageImports ifNil: [ packageImports := (OPUMLToManyLinks on: self identity opposite: #importingNamespace:) slotSelector: #packageImports; beComposite; yourself ]
]

{ #category : 'accessing' }
OPUMLNamespace >> packageImports: aPackageImport [
	"References the PackageImports owned by the Namespace."
	self packageImports replaceAllWith: aPackageImport
]

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> visibility [
	^ (sharedGeneralizations at: #NamedElement) visibility
]

{ #category : 'accessing - NamedElement' }
OPUMLNamespace >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #NamedElement) visibility: aVisibilityKind
]
