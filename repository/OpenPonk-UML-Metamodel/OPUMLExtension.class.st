"
An extension is used to indicate that the properties of a metaclass are extended through a stereotype, and gives the ability to flexibly add (and later remove) stereotypes to classes.
"
Class {
	#name : 'OPUMLExtension',
	#superclass : 'OPUMLElement',
	#category : 'OpenPonk-UML-Metamodel-Packages',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Packages'
}

{ #category : 'operations - Classifier' }
OPUMLExtension >> allAttributes [
	^ (sharedGeneralizations at: #Classifier) allAttributes
]

{ #category : 'operations - Classifier' }
OPUMLExtension >> allParents [
	^ (sharedGeneralizations at: #Classifier) allParents
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> attributes [
	"All of the Properties that are direct (i.e., not inherited or imported) attributes of the Classifier."
	self == self identity ifFalse: [ ^ self identity attributes ].
	^ #(  )
]

{ #category : 'accessing - NamedElement' }
OPUMLExtension >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLExtension >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> collaborationUses [
	^ (sharedGeneralizations at: #Classifier) collaborationUses
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> collaborationUses: aCollaborationUse [
	(sharedGeneralizations at: #Classifier) collaborationUses: aCollaborationUse
]

{ #category : 'accessing - Namespace' }
OPUMLExtension >> elementImports [
	^ (sharedGeneralizations at: #Namespace) elementImports
]

{ #category : 'accessing - Namespace' }
OPUMLExtension >> elementImports: anElementImport [
	(sharedGeneralizations at: #Namespace) elementImports: anElementImport
]

{ #category : 'accessing - Association' }
OPUMLExtension >> endTypes [
	^ (sharedGeneralizations at: #Association) endTypes
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> features [
	"Specifies each Feature directly defined in the classifier. Note that there may be members of the Classifier that are of the type Feature but are not included, e.g., inherited features."
	self == self identity ifFalse: [ ^ self identity features ].
	^ self ownedEnd ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'operations - Classifier' }
OPUMLExtension >> general [
	^ (sharedGeneralizations at: #Classifier) general
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> generalizations [
	^ (sharedGeneralizations at: #Classifier) generalizations
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> generalizations: aGeneralization [
	(sharedGeneralizations at: #Classifier) generalizations: aGeneralization
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> generals [
	^ (sharedGeneralizations at: #Classifier) generals
]

{ #category : 'accessing - Namespace' }
OPUMLExtension >> importedMembers [
	^ (sharedGeneralizations at: #Namespace) importedMembers
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> inheritedMembers [
	^ (sharedGeneralizations at: #Classifier) inheritedMembers
]

{ #category : 'initialization' }
OPUMLExtension >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #Association.
	}
]

{ #category : 'initialization' }
OPUMLExtension >> initializeSharedGeneralizations [
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Namespace put: (OPUMLNamespace newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Type put: (OPUMLType newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #TemplateableElement put: (OPUMLTemplateableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #RedefinableElement put: (OPUMLRedefinableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Classifier put: (OPUMLClassifier newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Association put: (OPUMLAssociation newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #Extension put: self.
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> isAbstract [
	^ (sharedGeneralizations at: #Classifier) isAbstract
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> isAbstract: aBoolean [
	(sharedGeneralizations at: #Classifier) isAbstract: aBoolean
]

{ #category : 'accessing - Association' }
OPUMLExtension >> isDerived [
	^ (sharedGeneralizations at: #Association) isDerived
]

{ #category : 'accessing - Association' }
OPUMLExtension >> isDerived: aBoolean [
	(sharedGeneralizations at: #Association) isDerived: aBoolean
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> isFinalSpecialization [
	^ (sharedGeneralizations at: #Classifier) isFinalSpecialization
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> isFinalSpecialization: aBoolean [
	(sharedGeneralizations at: #Classifier) isFinalSpecialization: aBoolean
]

{ #category : 'accessing - RedefinableElement' }
OPUMLExtension >> isLeaf [
	^ (sharedGeneralizations at: #RedefinableElement) isLeaf
]

{ #category : 'accessing - RedefinableElement' }
OPUMLExtension >> isLeaf: aBoolean [
	(sharedGeneralizations at: #RedefinableElement) isLeaf: aBoolean
]

{ #category : 'operations' }
OPUMLExtension >> isRequired [
	"The query isRequired() is true if the owned end has a multiplicity with the lower bound of 1."
	
	"{OCL} result = (ownedEnd.lowerBound() = 1)"
	
	^ self ownedEnd lowerBound = 1

]

{ #category : 'operations - stubs' }
OPUMLExtension >> isRequiredStub [
	"The query isRequired() is true if the owned end has a multiplicity with the lower bound of 1."
	
	"{OCL} result = (ownedEnd.lowerBound() = 1)"
	
	self notYetImplemented

]

{ #category : 'accessing - Association' }
OPUMLExtension >> memberEnds [
	^ (sharedGeneralizations at: #Association) memberEnds
]

{ #category : 'accessing - Association' }
OPUMLExtension >> memberEnds: aProperty [
	(sharedGeneralizations at: #Association) memberEnds: aProperty
]

{ #category : 'accessing - Namespace' }
OPUMLExtension >> members [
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

{ #category : 'operations' }
OPUMLExtension >> metaclass [
	"The query metaclass() returns the metaclass that is being extended (as opposed to the extending stereotype)."
	
	"{OCL} result = (metaclassEnd().type.oclAsType(Class))"
	
	^ self metaclassEnd type

]

{ #category : 'operations' }
OPUMLExtension >> metaclassEnd [
	"The query metaclassEnd() returns the Property that is typed by a metaclass (as opposed to a stereotype)."

	"{OCL} result = (memberEnd->reject(p | ownedEnd->includes(p.oclAsType(ExtensionEnd)))->any(true))"

	^ self memberEnds detect: [ :each | each ~= self ownedEnd ]
]

{ #category : 'operations - stubs' }
OPUMLExtension >> metaclassEndStub [
	"The query metaclassEnd() returns the Property that is typed by a metaclass (as opposed to a stereotype)."
	
	"{OCL} result = (memberEnd->reject(p | ownedEnd->includes(p.oclAsType(ExtensionEnd)))->any(true))"
	
	self notYetImplemented

]

{ #category : 'operations - stubs' }
OPUMLExtension >> metaclassStub [
	"The query metaclass() returns the metaclass that is being extended (as opposed to the extending stereotype)."
	
	"{OCL} result = (metaclassEnd().type.oclAsType(Class))"
	
	self notYetImplemented

]

{ #category : 'accessing - NamedElement' }
OPUMLExtension >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLExtension >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLExtension >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLExtension >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLExtension >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing - Association' }
OPUMLExtension >> navigableOwnedEnds [
	^ (sharedGeneralizations at: #Association) navigableOwnedEnds
]

{ #category : 'accessing - Association' }
OPUMLExtension >> navigableOwnedEnds: aProperty [
	(sharedGeneralizations at: #Association) navigableOwnedEnds: aProperty
]

{ #category : 'accessing' }
OPUMLExtension >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self collaborationUses do: [ :each | collectedElements addIfNotPresent: each ].
	self elementImports do: [ :each | collectedElements addIfNotPresent: each ].
	self generalizations do: [ :each | collectedElements addIfNotPresent: each ].
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedEnd ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedTemplateSignature ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	self packageImports do: [ :each | collectedElements addIfNotPresent: each ].
	self substitutions do: [ :each | collectedElements addIfNotPresent: each ].
	self templateBindings do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing' }
OPUMLExtension >> ownedEnd [
	"References the end of the extension that is typed by a Stereotype."
	^ self ownedEnds ifEmpty: [ nil ] ifNotEmpty: [ :items | items first ]
]

{ #category : 'accessing' }
OPUMLExtension >> ownedEnd: anExtensionEnd [
	"References the end of the extension that is typed by a Stereotype."
	self ownedEnds: (anExtensionEnd ifNil: [ #(  ) ] ifNotNil: [ { anExtensionEnd } ])
]

{ #category : 'accessing - Association' }
OPUMLExtension >> ownedEnds [
	^ (sharedGeneralizations at: #Association) ownedEnds
]

{ #category : 'accessing - Association' }
OPUMLExtension >> ownedEnds: aProperty [
	(sharedGeneralizations at: #Association) ownedEnds: aProperty
]

{ #category : 'accessing - Namespace' }
OPUMLExtension >> ownedMembers [
	"A collection of NamedElements owned by the Namespace."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedMembers ].
	collectedElements := OrderedCollection new.
	self ownedEnd ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedRules do: [ :each | collectedElements addIfNotPresent: each ].
	self ownedUseCases do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - Namespace' }
OPUMLExtension >> ownedRules [
	^ (sharedGeneralizations at: #Namespace) ownedRules
]

{ #category : 'accessing - Namespace' }
OPUMLExtension >> ownedRules: aConstraint [
	(sharedGeneralizations at: #Namespace) ownedRules: aConstraint
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> ownedTemplateSignature [
	^ (sharedGeneralizations at: #Classifier) ownedTemplateSignature
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> ownedTemplateSignature: aRedefinableTemplateSignature [
	(sharedGeneralizations at: #Classifier) ownedTemplateSignature: aRedefinableTemplateSignature
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> ownedUseCases [
	^ (sharedGeneralizations at: #Classifier) ownedUseCases
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> ownedUseCases: anUseCase [
	(sharedGeneralizations at: #Classifier) ownedUseCases: anUseCase
]

{ #category : 'accessing - ParameterableElement' }
OPUMLExtension >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLExtension >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - Type' }
OPUMLExtension >> package [
	^ (sharedGeneralizations at: #Type) package
]

{ #category : 'accessing - Type' }
OPUMLExtension >> package: aPackage [
	(sharedGeneralizations at: #Type) package: aPackage
]

{ #category : 'accessing - Namespace' }
OPUMLExtension >> packageImports [
	^ (sharedGeneralizations at: #Namespace) packageImports
]

{ #category : 'accessing - Namespace' }
OPUMLExtension >> packageImports: aPackageImport [
	(sharedGeneralizations at: #Namespace) packageImports: aPackageImport
]

{ #category : 'operations - Classifier' }
OPUMLExtension >> parents [
	^ (sharedGeneralizations at: #Classifier) parents
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> powertypeExtents [
	^ (sharedGeneralizations at: #Classifier) powertypeExtents
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> powertypeExtents: aGeneralizationSet [
	(sharedGeneralizations at: #Classifier) powertypeExtents: aGeneralizationSet
]

{ #category : 'accessing - NamedElement' }
OPUMLExtension >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> redefinedClassifiers [
	^ (sharedGeneralizations at: #Classifier) redefinedClassifiers
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> redefinedClassifiers: aClassifier [
	(sharedGeneralizations at: #Classifier) redefinedClassifiers: aClassifier
]

{ #category : 'accessing - RedefinableElement' }
OPUMLExtension >> redefinedElements [
	"The RedefinableElement that is being redefined by this element."
	self == self identity ifFalse: [ ^ self identity redefinedElements ].
	^ self redefinedClassifiers asArray
]

{ #category : 'accessing - RedefinableElement' }
OPUMLExtension >> redefinitionContexts [
	"The contexts that this element may be redefined from."
	self == self identity ifFalse: [ ^ self identity redefinitionContexts ].
	^ #(  )
]

{ #category : 'accessing - Relationship' }
OPUMLExtension >> relatedElements [
	"Specifies the elements related by the Relationship."
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	^ self endTypes asArray
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> representation [
	^ (sharedGeneralizations at: #Classifier) representation
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> representation: aCollaborationUse [
	(sharedGeneralizations at: #Classifier) representation: aCollaborationUse
]

{ #category : 'subsetting' }
OPUMLExtension >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #collaborationUses ifTrue: [ ^ #( #representation: ) ].
	aSlotSelector == #memberEnds ifTrue: [ ^ #( #ownedEnds ) ].
	aSlotSelector == #ownedEnds ifTrue: [ ^ #( #navigableOwnedEnds ) ].
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> substitutions [
	^ (sharedGeneralizations at: #Classifier) substitutions
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> substitutions: aSubstitution [
	(sharedGeneralizations at: #Classifier) substitutions: aSubstitution
]

{ #category : 'accessing - TemplateableElement' }
OPUMLExtension >> templateBindings [
	^ (sharedGeneralizations at: #TemplateableElement) templateBindings
]

{ #category : 'accessing - TemplateableElement' }
OPUMLExtension >> templateBindings: aTemplateBinding [
	(sharedGeneralizations at: #TemplateableElement) templateBindings: aTemplateBinding
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> templateParameter [
	^ (sharedGeneralizations at: #Classifier) templateParameter
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> templateParameter: aClassifierTemplateParameter [
	(sharedGeneralizations at: #Classifier) templateParameter: aClassifierTemplateParameter
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> useCases [
	^ (sharedGeneralizations at: #Classifier) useCases
]

{ #category : 'accessing - Classifier' }
OPUMLExtension >> useCases: anUseCase [
	(sharedGeneralizations at: #Classifier) useCases: anUseCase
]

{ #category : 'accessing - PackageableElement' }
OPUMLExtension >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLExtension >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
