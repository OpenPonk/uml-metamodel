"
A link is a tuple of values that refer to typed objects.  An Association classifies a set of links, each of which is an instance of the Association.  Each value in the link refers to an instance of the type of the corresponding end of the Association.

"
Class {
	#name : 'OPUMLAssociation',
	#superclass : 'OPUMLElement',
	#instVars : [
		'isDerived',
		'memberEnds',
		'navigableOwnedEnds',
		'ownedEnds'
	],
	#category : 'OpenPonk-UML-Metamodel-StructuredClassifiers',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'StructuredClassifiers'
}

{ #category : 'operations - Classifier' }
OPUMLAssociation >> allAttributes [
	^ (sharedGeneralizations at: #Classifier) allAttributes
]

{ #category : 'operations - Classifier' }
OPUMLAssociation >> allParents [
	^ (sharedGeneralizations at: #Classifier) allParents
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> attributes [
	"All of the Properties that are direct (i.e., not inherited or imported) attributes of the Classifier."
	self == self identity ifFalse: [ ^ self identity attributes ].
	^ #(  )
]

{ #category : 'accessing - NamedElement' }
OPUMLAssociation >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLAssociation >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> collaborationUses [
	^ (sharedGeneralizations at: #Classifier) collaborationUses
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> collaborationUses: aCollaborationUse [
	(sharedGeneralizations at: #Classifier) collaborationUses: aCollaborationUse
]

{ #category : 'accessing - Namespace' }
OPUMLAssociation >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLAssociation >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'operations - stubs' }
OPUMLAssociation >> endTypeStub [
	"endType is derived from the types of the member ends."
	
	"{OCL} result = (memberEnd->collect(type)->asSet())"
	
	self notYetImplemented

]

{ #category : 'accessing' }
OPUMLAssociation >> endTypes [
	"The Classifiers that are used as types of the ends of the Association."

	| result |
	result := OrderedCollection new.
	self memberEnds do: [ :each | each type ifNotNil: [ :endType | result addIfNotPresent: endType ] ].
	^ result asArray
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> features [
	"Specifies each Feature directly defined in the classifier. Note that there may be members of the Classifier that are of the type Feature but are not included, e.g., inherited features."
	self == self identity ifFalse: [ ^ self identity features ].
	^ self ownedEnds asArray
]

{ #category : 'operations - Classifier' }
OPUMLAssociation >> general [
	^ (sharedGeneralizations at: #Classifier) general
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> generalizations [
	^ (sharedGeneralizations at: #Classifier) generalizations
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> generalizations: aGeneralization [
	(sharedGeneralizations at: #Classifier) generalizations: aGeneralization
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> generals [
	^ (sharedGeneralizations at: #Classifier) generals
]

{ #category : 'accessing - Namespace' }
OPUMLAssociation >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> inheritedMembers [
	^ (sharedGeneralizations at: #Classifier) inheritedMembers
]

{ #category : 'initialization' }
OPUMLAssociation >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Relationship.
		sharedGeneralizations at: #Classifier.
	}
]

{ #category : 'initialization' }
OPUMLAssociation >> initializeSharedGeneralizations [
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Type put: (OPUMLType newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #TemplateableElement put: (OPUMLTemplateableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Classifier put: (OPUMLClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Association put: self.
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> isAbstract [
	^ (sharedGeneralizations at: #Classifier) isAbstract
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> isAbstract: aBoolean [
	(sharedGeneralizations at: #Classifier) isAbstract: aBoolean
]

{ #category : 'accessing' }
OPUMLAssociation >> isDerived [
	"Specifies whether the Association is derived from other model elements such as other Associations."
	^ isDerived ifNil: [ isDerived := false ]
]

{ #category : 'accessing' }
OPUMLAssociation >> isDerived: aBoolean [
	"Specifies whether the Association is derived from other model elements such as other Associations."
	isDerived := aBoolean
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> isFinalSpecialization [
	^ (sharedGeneralizations at: #Classifier) isFinalSpecialization
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> isFinalSpecialization: aBoolean [
	(sharedGeneralizations at: #Classifier) isFinalSpecialization: aBoolean
]

{ #category : 'accessing - RedefinableElement' }
OPUMLAssociation >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLAssociation >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'accessing' }
OPUMLAssociation >> memberEnds [
	"Each end represents participation of instances of the Classifier connected to the end in links of the Association."
	^ memberEnds ifNil: [ memberEnds := (OPUMLToManyLinks on: self identity opposite: #association:) slotSelector: #memberEnds; yourself ]
]

{ #category : 'accessing' }
OPUMLAssociation >> memberEnds: aProperty [
	"Each end represents participation of instances of the Classifier connected to the end in links of the Association."
	self memberEnds replaceAllWith: aProperty
]

{ #category : 'accessing - Namespace' }
OPUMLAssociation >> members [
	"A collection of NamedElements identifiable within the Namespace, either by being owned or by being introduced by importing or inheritance."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity members ].
	collectedElements := OrderedCollection new.
	self importedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self inheritedMembers do: [ :each | collectedElements addIfNotPresent: each ].
	self memberEnds do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - NamedElement' }
OPUMLAssociation >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLAssociation >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLAssociation >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLAssociation >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLAssociation >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLAssociation >> navigableOwnedEnds [
	"The navigable ends that are owned by the Association itself."
	^ navigableOwnedEnds ifNil: [ navigableOwnedEnds := (OPUMLToManyLinks on: self identity) supersetSelectors: #( #ownedEnds ); yourself ]
]

{ #category : 'accessing' }
OPUMLAssociation >> navigableOwnedEnds: aProperty [
	"The navigable ends that are owned by the Association itself."
	self navigableOwnedEnds replaceAllWith: aProperty
]

{ #category : 'accessing' }
OPUMLAssociation >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self collaborationUses do: [ :each | collectedElements addIfNotPresent: each ].
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self generalizations do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedEnds do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedTemplateSignature ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self substitutions do: [ :each | collectedElements addIfNotPresent: each ].
	self templateBindings do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLAssociation >> ownedEnds [
	"The ends that are owned by the Association itself."
	^ ownedEnds ifNil: [ ownedEnds := (OPUMLToManyLinks on: self identity opposite: #owningAssociation:) slotSelector: #ownedEnds; beComposite; beNamespaceMember; supersetSelectors: #( #memberEnds ); yourself ]
]

{ #category : 'accessing' }
OPUMLAssociation >> ownedEnds: aProperty [
	"The ends that are owned by the Association itself."
	self ownedEnds replaceAllWith: aProperty
]

{ #category : 'accessing - Namespace' }
OPUMLAssociation >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self ownedEnds do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLAssociation >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLAssociation >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> ownedTemplateSignature [
	^ (sharedGeneralizations at: #Classifier) ownedTemplateSignature
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> ownedTemplateSignature: aRedefinableTemplateSignature [
	(sharedGeneralizations at: #Classifier) ownedTemplateSignature: aRedefinableTemplateSignature
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> ownedUseCases [
	^ (sharedGeneralizations at: #Classifier) ownedUseCases
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> ownedUseCases: anUseCase [
	(sharedGeneralizations at: #Classifier) ownedUseCases: anUseCase
]

{ #category : 'accessing - ParameterableElement' }
OPUMLAssociation >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLAssociation >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - Type' }
OPUMLAssociation >> package [
	^ (sharedGeneralizations at: #Type) package
]

{ #category : 'accessing - Type' }
OPUMLAssociation >> package: aPackage [
	(sharedGeneralizations at: #Type) package: aPackage
]

{ #category : 'accessing - Namespace' }
OPUMLAssociation >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLAssociation >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'operations - Classifier' }
OPUMLAssociation >> parents [
	^ (sharedGeneralizations at: #Classifier) parents
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> powertypeExtents [
	^ (sharedGeneralizations at: #Classifier) powertypeExtents
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> powertypeExtents: aGeneralizationSet [
	(sharedGeneralizations at: #Classifier) powertypeExtents: aGeneralizationSet
]

{ #category : 'printing' }
OPUMLAssociation >> printOn: aStream [

	| ends |
	aStream << 'an ' << self class name << '('.
	self name ifNotNil: [ :existingName |
		existingName ifNotEmpty: [
			existingName printOn: aStream.
			aStream << ': ' ] ].
	ends := self memberEnds asOrderedCollection.
	self ownedEnds do: [ :each | ends addIfNotPresent: each ].
	ends
		ifEmpty: [ aStream << 'nil -> nil' ]
		ifNotEmpty: [ :properties |
			properties
				do: [ :each |
					each type
						ifNil: [ aStream << 'nil' ]
						ifNotNil: [ :type | type printAsClassifierNameOn: aStream ] ]
				separatedBy: [ aStream << ' -> ' ] ].
	aStream << ')'
]

{ #category : 'accessing - NamedElement' }
OPUMLAssociation >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> redefinedClassifiers [
	^ (sharedGeneralizations at: #Classifier) redefinedClassifiers
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> redefinedClassifiers: aClassifier [
	(sharedGeneralizations at: #Classifier) redefinedClassifiers: aClassifier
]

{ #category : 'accessing - RedefinableElement' }
OPUMLAssociation >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedClassifiers asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLAssociation >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing - Relationship' }
OPUMLAssociation >> relatedElements [
	"Specifies the elements related by the Relationship."
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	^ self endTypes asArray
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> representation [
	^ (sharedGeneralizations at: #Classifier) representation
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> representation: aCollaborationUse [
	(sharedGeneralizations at: #Classifier) representation: aCollaborationUse
]

{ #category : 'subsetting' }
OPUMLAssociation >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #collaborationUses ifTrue: [ ^ #( #representation: ) ].
	aSlotSelector == #memberEnds ifTrue: [ ^ #( #ownedEnds ) ].
	aSlotSelector == #ownedEnds ifTrue: [ ^ #( #navigableOwnedEnds ) ].
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> substitutions [
	^ (sharedGeneralizations at: #Classifier) substitutions
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> substitutions: aSubstitution [
	(sharedGeneralizations at: #Classifier) substitutions: aSubstitution
]

{ #category : 'accessing - TemplateableElement' }
OPUMLAssociation >> templateBindings [
	^ (sharedGeneralizations at: #TemplateableElement) templateBindings
]

{ #category : 'accessing - TemplateableElement' }
OPUMLAssociation >> templateBindings: aTemplateBinding [
	(sharedGeneralizations at: #TemplateableElement) templateBindings: aTemplateBinding
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> templateParameter [
	^ (sharedGeneralizations at: #Classifier) templateParameter
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> templateParameter: aClassifierTemplateParameter [
	(sharedGeneralizations at: #Classifier) templateParameter: aClassifierTemplateParameter
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> useCases [
	^ (sharedGeneralizations at: #Classifier) useCases
]

{ #category : 'accessing - Classifier' }
OPUMLAssociation >> useCases: anUseCase [
	(sharedGeneralizations at: #Classifier) useCases: anUseCase
]

{ #category : 'accessing - PackageableElement' }
OPUMLAssociation >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLAssociation >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
