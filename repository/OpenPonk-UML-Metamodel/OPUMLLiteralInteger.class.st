"
A LiteralInteger is a specification of an Integer value.
"
Class {
	#name : 'OPUMLLiteralInteger',
	#superclass : 'OPUMLElement',
	#instVars : [
		'value'
	],
	#category : 'OpenPonk-UML-Metamodel-Values',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'Values'
}

{ #category : 'operations - ValueSpecification' }
OPUMLLiteralInteger >> booleanValue [
	^ (sharedGeneralizations at: #ValueSpecification) booleanValue
]

{ #category : 'accessing - NamedElement' }
OPUMLLiteralInteger >> clientDependencies [
	^ (sharedGeneralizations at: #NamedElement) clientDependencies
]

{ #category : 'accessing - NamedElement' }
OPUMLLiteralInteger >> clientDependencies: aDependency [
	(sharedGeneralizations at: #NamedElement) clientDependencies: aDependency
]

{ #category : 'initialization' }
OPUMLLiteralInteger >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #LiteralSpecification.
	}
]

{ #category : 'initialization' }
OPUMLLiteralInteger >> initializeSharedGeneralizations [
	sharedGeneralizations at: #NamedElement put: (OPUMLNamedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ParameterableElement put: (OPUMLParameterableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #TypedElement put: (OPUMLTypedElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageableElement put: (OPUMLPackageableElement newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #ValueSpecification put: (OPUMLValueSpecification newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #LiteralSpecification put: (OPUMLLiteralSpecification newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #LiteralInteger put: self.
]

{ #category : 'operations' }
OPUMLLiteralInteger >> integerValue [
	"The query integerValue() gives the value."
	
	"{OCL} result = (value)"
	
	^ self value

]

{ #category : 'operations - stubs' }
OPUMLLiteralInteger >> integerValueStub [
	"The query integerValue() gives the value."
	
	"{OCL} result = (value)"
	
	self notYetImplemented

]

{ #category : 'operations' }
OPUMLLiteralInteger >> isComputable [
	"The query isComputable() is redefined to be true."
	
	"{OCL} result = (true)"
	
	^ true

]

{ #category : 'operations - stubs' }
OPUMLLiteralInteger >> isComputableStub [
	"The query isComputable() is redefined to be true."
	
	"{OCL} result = (true)"
	
	self notYetImplemented

]

{ #category : 'operations - ValueSpecification' }
OPUMLLiteralInteger >> isNull [
	^ (sharedGeneralizations at: #ValueSpecification) isNull
]

{ #category : 'accessing - NamedElement' }
OPUMLLiteralInteger >> name [
	^ (sharedGeneralizations at: #NamedElement) name
]

{ #category : 'accessing - NamedElement' }
OPUMLLiteralInteger >> name: aString [
	(sharedGeneralizations at: #NamedElement) name: aString
]

{ #category : 'accessing - NamedElement' }
OPUMLLiteralInteger >> nameExpression [
	^ (sharedGeneralizations at: #NamedElement) nameExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLLiteralInteger >> nameExpression: aStringExpression [
	(sharedGeneralizations at: #NamedElement) nameExpression: aStringExpression
]

{ #category : 'accessing - NamedElement' }
OPUMLLiteralInteger >> namespace [
	^ (sharedGeneralizations at: #NamedElement) namespace
]

{ #category : 'accessing' }
OPUMLLiteralInteger >> ownedElements [
	"The Elements owned by this Element."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity ownedElements ].
	collectedElements := OrderedCollection new.
	self nameExpression ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self ownedComments do: [ :each | collectedElements addIfNotPresent: each ].
	^ collectedElements asArray
]

{ #category : 'accessing - ParameterableElement' }
OPUMLLiteralInteger >> owningTemplateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) owningTemplateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLLiteralInteger >> owningTemplateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) owningTemplateParameter: aTemplateParameter
]

{ #category : 'accessing - NamedElement' }
OPUMLLiteralInteger >> qualifiedName [
	^ (sharedGeneralizations at: #NamedElement) qualifiedName
]

{ #category : 'operations - ValueSpecification' }
OPUMLLiteralInteger >> realValue [
	^ (sharedGeneralizations at: #ValueSpecification) realValue
]

{ #category : 'operations - ValueSpecification' }
OPUMLLiteralInteger >> stringValue [
	^ (sharedGeneralizations at: #ValueSpecification) stringValue
]

{ #category : 'subsetting' }
OPUMLLiteralInteger >> subsetSelectorsFor: aSlotSelector [
	aSlotSelector == #templateParameter: ifTrue: [ ^ #( #owningTemplateParameter: ) ].
	^ #(  )
]

{ #category : 'accessing - ParameterableElement' }
OPUMLLiteralInteger >> templateParameter [
	^ (sharedGeneralizations at: #ParameterableElement) templateParameter
]

{ #category : 'accessing - ParameterableElement' }
OPUMLLiteralInteger >> templateParameter: aTemplateParameter [
	(sharedGeneralizations at: #ParameterableElement) templateParameter: aTemplateParameter
]

{ #category : 'accessing - TypedElement' }
OPUMLLiteralInteger >> type [
	^ (sharedGeneralizations at: #TypedElement) type
]

{ #category : 'accessing - TypedElement' }
OPUMLLiteralInteger >> type: aType [
	(sharedGeneralizations at: #TypedElement) type: aType
]

{ #category : 'operations - ValueSpecification' }
OPUMLLiteralInteger >> unlimitedValue [
	^ (sharedGeneralizations at: #ValueSpecification) unlimitedValue
]

{ #category : 'evaluating' }
OPUMLLiteralInteger >> value [
	"The specified Integer value."
	^ value ifNil: [ value := 0 ]
]

{ #category : 'accessing' }
OPUMLLiteralInteger >> value: anInteger [
	"The specified Integer value."
	value := anInteger
]

{ #category : 'accessing - PackageableElement' }
OPUMLLiteralInteger >> visibility [
	^ (sharedGeneralizations at: #PackageableElement) visibility
]

{ #category : 'accessing - PackageableElement' }
OPUMLLiteralInteger >> visibility: aVisibilityKind [
	(sharedGeneralizations at: #PackageableElement) visibility: aVisibilityKind
]
